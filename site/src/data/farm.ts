// Everything that changes from year to year lives in this file.
// Edit it, push, and the site rebuilds.

export const farm = {
  name: 'Southern Promiseland Farm',
  street: '1212 Raygan Lane',
  city: 'Kiln, MS 39556',
  // TODO: confirm with the farm. Taken from a public directory.
  phone: '228-255-4866',
};

export const directionsUrl =
  'https://www.google.com/maps/dir/?api=1&destination=' +
  encodeURIComponent(`${farm.street}, ${farm.city}`);

export const phoneUrl = `tel:+1${farm.phone.replaceAll('-', '')}`;

// Shown above the hours. Change this when the season opens and closes.
export const seasonMessage =
  'The maze is closed for the year and opens again in the fall. Here is how the 2026 season ran.';

// TODO: confirm with the farm. Listings disagree on Saturday closing (8 or 9 pm)
// and on whether every Sunday was open.
export const visitFacts = [
  { label: 'Season', value: 'September 26 to November 1, 2026' },
  { label: 'Saturday', value: '11 am to 8 pm' },
  { label: 'Sunday', value: '1 pm to 4 pm' },
  { label: 'Halloween', value: '11 am to 3 pm' },
  { label: 'Ages 3 and up', value: '$10' },
  { label: 'Ages 2 and under', value: 'Free with a paying adult' },
];

export const beforeYouCome = [
  { lead: 'Bring cash.', rest: "We don't take cards." },
  { lead: 'Leave pets at home.', rest: '' },
  { lead: 'No smoking or e-cigarettes', rest: 'at the maze.' },
  { lead: 'No masks', rest: 'at the maze.' },
];

export const thingsToDo = [
  {
    heading: 'In the corn',
    items: [
      { name: 'The 10-acre maze', detail: 'Cut by GPS, with a new design every year.' },
      { name: 'Farm Scene Investigation', detail: 'Solve the mystery as you go.' },
      { name: 'Grass maze', detail: 'A smaller one to warm up on.' },
    ],
  },
  {
    heading: 'With the animals',
    items: [
      { name: 'Farm animals', detail: 'See them up close.' },
      { name: 'Cow milking', detail: 'Try it on our milking simulator.' },
      { name: 'Roping arena', detail: 'Test your rope hand.' },
    ],
  },
  {
    heading: 'Going for a ride',
    items: [
      { name: 'Hayrides', detail: 'Pulled by a tractor.' },
      { name: 'Cow train', detail: 'All aboard, little ones.' },
    ],
  },
  {
    heading: 'Taking it easy',
    items: [
      { name: 'Pumpkin patch', detail: 'Pick one to take home.' },
      { name: 'Play and picnic area', detail: 'Room to run and a place to sit.' },
      { name: 'Concessions', detail: 'Snacks and drinks.' },
    ],
  },
];
